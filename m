From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: don't leave vde1.ctl around
Date: Sat, 28 Mar 2020 20:17:55 +0000
Message-ID: <83598.c605513907@nixpkgs.nixlore.dev>
In-Reply-To: <83598@nixpkgs.nixlore.dev>
References: <83598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83598#issuecomment-605513907
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use tempdir, PTAL. There's extra directory level because vde changes the permissions to 777 which feels wrong in /tmp (but probably doesn't matter).
