From: "bmorphism" <bmorphism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkfan levels option to control actuation points
Date: Thu, 07 Jan 2016 10:52:32 +0000
Message-ID: <12086.c169628143@nixpkgs.nixlore.dev>
In-Reply-To: <12086@nixpkgs.nixlore.dev>
References: <12086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12086#issuecomment-169628143
X-GitHub-Login: bmorphism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas For my ThinkPad T430, I have:

  services.thinkfan.levels = ''
    (0,     0,      45)
    (1,     40,     60)
    (2,     45,     65)
    (3,     50,     75)
    (4,     55,     80)
    (5,     60,     85)
    (7,     65,     32767)
  '';
