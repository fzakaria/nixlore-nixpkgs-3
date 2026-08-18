From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] risor: 2.1.0 -> 2.3.0
Date: Tue, 18 Aug 2026 21:43:03 +0000
Message-ID: <553785.r4966030312@nixpkgs.nixlore.dev>
In-Reply-To: <553785@nixpkgs.nixlore.dev>
References: <553785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553785#pullrequestreview-4966030312
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260818214303.fP_bJoAtfzciUfbcMlhU4lcOyEMZOTjtI0MGLJiMlio@z>

Changes requested.

Also set 
```
        -X main.commit={{ .Commit }}
        -X main.date={{ .Date }}
```
