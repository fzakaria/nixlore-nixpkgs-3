From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin.startdde: init at 5.0.1
Date: Sun, 11 Aug 2019 19:01:00 +0000
Message-ID: <63813.c520251925@nixpkgs.nixlore.dev>
In-Reply-To: <63813@nixpkgs.nixlore.dev>
References: <63813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63813#issuecomment-520251925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d080461209327a8660e0af8891264e1db52dc145..d64bb6d2d337338234d31f4ed9696c9140278bd6 fixed the aforementioned issue.

Though there is an issue with usability:
![Screenshot from 2019-08-11 14 58 05](https://user-images.githubusercontent.com/28888242/62838328-882f9e00-bc48-11e9-9aa1-6dfef3eb4ef2.png)

Certain applications don't get their respective icons in `dde-launcher`.
I'm not expecting that logic to be implemented in that software though (lower in deepin).

---

Other than this I think I'll give this a boot entry on my machine to test it further.
