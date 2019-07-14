From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sun, 14 Jul 2019 15:07:29 +0000
Message-ID: <64705.c511210441@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511210441
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark Thanks for looking into this. I should note that I have a second 'steam library' setup so all my games are installed into `/opt/steamapps`. I tried moving a game into the standard library location but had the same results.

Output of your script:
```
{'0': {}}
{'0': {'Priority': '75', 'config': '', 'name': 'proton_316_beta'},
 '2147483649': {'Priority': '250', 'config': '', 'name': 'proton_316_beta'},
 '2147483650': {'Priority': '250', 'config': '', 'name': 'proton_316_beta'},
 '2147483652': {'Priority': '250', 'config': '', 'name': 'proton_316_beta'},
 '405310': {'Priority': '250', 'config': '', 'name': ''}}
```
