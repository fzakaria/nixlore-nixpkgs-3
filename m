From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOs from another OS: Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Date: Tue, 11 Sep 2018 14:47:20 +0000
Message-ID: <46098.c420300644@nixpkgs.nixlore.dev>
In-Reply-To: <46098@nixpkgs.nixlore.dev>
References: <46098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46098#issuecomment-420300644
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah please file a report at https://github.com/systemd/systemd. I presume they use RENAME_NOREPLACE there for a reason.
