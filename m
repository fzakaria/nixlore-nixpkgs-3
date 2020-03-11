From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager doesn't save config
Date: Wed, 11 Mar 2020 09:10:43 +0000
Message-ID: <67736.c597521611@nixpkgs.nixlore.dev>
In-Reply-To: <67736@nixpkgs.nixlore.dev>
References: <67736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67736#issuecomment-597521611
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this issue (and duplicates) indicate we should have a `programs.virt-manager.enable` that sets `programs.dconf.enable`?
