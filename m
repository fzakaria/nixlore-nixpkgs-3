From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Sun, 11 Nov 2018 11:07:51 +0000
Message-ID: <31358.c437660879@nixpkgs.nixlore.dev>
In-Reply-To: <31358@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#issuecomment-437660879
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to work on this as I want to host my own gitlab instance, but I'm not very good at nix still.

One other problem with having the secret in the config is that you can't upload your config anywhere without "cleaning" it first. It would be great if there was a `mkSecretOption` or so that would automatically correspond to a path with the correct permissions where the secret is generated and stored.
