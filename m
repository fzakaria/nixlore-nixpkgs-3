From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Fri, 20 Apr 2018 15:57:16 +0000
Message-ID: <30881.c383141519@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-383141519
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, please use the `bundlerEnv{}.wrappedRuby` and also `bundlerEnv{}.bundler` instead of the global nixpkgs ones. That should alleviate 99% of the problems.
Edit: also, never run `bundler exec`, it's evil!
