From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOs from another OS: Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Date: Tue, 11 Sep 2018 09:30:28 +0000
Message-ID: <46098.c420209595@nixpkgs.nixlore.dev>
In-Reply-To: <46098@nixpkgs.nixlore.dev>
References: <46098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46098#issuecomment-420209595
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it supposed to be easy to fix, by removing for example the RENAME_NOREPLACE flag, or just manually add a condition? Should I create a bug report on bootctl side?
