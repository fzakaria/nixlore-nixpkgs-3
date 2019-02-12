From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitlab: Reply by email
Date: Tue, 12 Feb 2019 11:07:18 +0000
Message-ID: <36125.c462717632@nixpkgs.nixlore.dev>
In-Reply-To: <36125@nixpkgs.nixlore.dev>
References: <36125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36125#issuecomment-462717632
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bengcooper reading up on [GitLab's documentation](https://docs.gitlab.com/ee/administration/incoming_email.html#installations-from-source), it seems this is configuration nowadays.

Can you get it working by adding the options mentioned in the docs to `services.gitlab.extraConfig`?

If so, we probably should add that as regular options into the gitlab module.
