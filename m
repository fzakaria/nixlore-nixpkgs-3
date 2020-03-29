From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sun, 29 Mar 2020 11:34:40 +0000
Message-ID: <83479.c605622399@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-605622399
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Aaron, thanks for the review!

> regarding the steps required I think that sounds fine, but is there a need to document/describe to the user what to do, or is that obvious for users of this software?

I think that should be obvious from the [README](https://github.com/etesync/etesync-dav/#configuration-and-running) of the software itself. I'm still new to the Nix Community though so correct me if I'm wrong.

> I'm not familiar with this software but it sounds like something that should be behind ssl if exposed outside of `localhost`. Is this correct?

As noted above, I'll add support for this via `SSL_CERT_FILE` and `SSL_KEY_FILE`
