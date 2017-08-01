From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Tue, 01 Aug 2017 04:38:16 +0000
Message-ID: <27318.c319265562@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-319265562
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bd2e91e3a2` ought to be in `master`, according to `git log`. I got the same complaint about `libsystem_coretls` when I tried just changing the `nixpkgs` channel to unstable. EDIT: Ah, I see, the build is failing so it hasn't actually made it to unstable, yet.
