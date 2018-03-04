From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Sun, 04 Mar 2018 08:28:33 +0000
Message-ID: <30881.c370211214@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-370211214
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not only a problem with Gitlab but something we've seen with other Rails applications like frab, too. Our Ruby/Bundler infrastructure is somehow broken with this new version. Please fix this first before merging this.

Regarding Gitlab: I agree that we should probably drop Gitlab. It's a big maintenance burden.
