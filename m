From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 20:54:34 +0000
Message-ID: <84320.r387859986@nixpkgs.nixlore.dev>
In-Reply-To: <84320@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#pullrequestreview-387859986
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding SCons: That change for Python 3 shouldn't be required anymore as we finally merged #75877 which is now also in `master`. After a rebase you should be able to drop these SCons changes.
