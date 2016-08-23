From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Tue, 23 Aug 2016 15:23:48 +0000
Message-ID: <12895.c241768536@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-241768536
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TODO**:
- [x] move add-hardening -> add-hardening.sh (@globin)
- [x] use correct quotation in shell script for `-z relro` and `-z now` (@globin)
- [x] make LD feature check constant (@fpletz)
- [ ] recheck packages, services which were removed when broken in gcc update (possibly fixed on master) (@globin)
- [x] recheck the ccl hash (@fpletz)
