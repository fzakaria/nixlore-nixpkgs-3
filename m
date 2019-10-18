From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 17:22:36 +0000
Message-ID: <71288.c543846549@nixpkgs.nixlore.dev>
In-Reply-To: <71288@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#issuecomment-543846549
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash all the cocotb related commits into one
```
git reset HEAD~4
git add pkgs/
git commit -m "pythonPackages.cocotb: init at 1.2.0"
```
