From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Tue, 31 Dec 2019 17:55:24 +0000
Message-ID: <67338.c569966372@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#issuecomment-569966372
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mamueller You need to rebase your changes on top of our master branch to fix the merge conflict. Since we already updated to version 1.5.3, you should not need your parallel4Detection.patch anymore [1]. Also, you would need to address the review comments above.

[1] https://github.com/Unidata/netcdf4-python/commit/43ba3e54011d8e0dd3e055b069597eb92ffcf4bc
