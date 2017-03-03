From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapc: 2015-03.06 -> 1.0.0
Date: Fri, 03 Mar 2017 00:44:29 +0000
Message-ID: <23360.c283830187@nixpkgs.nixlore.dev>
In-Reply-To: <23360@nixpkgs.nixlore.dev>
References: <23360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23360#issuecomment-283830187
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 : 
➜  z2saf8i2snnhw1jhgvccr8420267im7q-pcapc-1.0.0 ./bin/pcapc ip and dst host 8.8.8.8 and dst port 53 and udp

results in:

15,40 0 0 12,21 0 12 2048,32 0 0 30,21 0 10 134744072,48 0 0 23,21 8 0 132,21 7 0 6,21 0 6 17,40 0 0 20,69 4 0 8191,177 0 0 14,72 0 0 16,21 0 1 53,6 0 0 4294967295,6 0 0 0,% 

on the tc filter, I am unsure what is wrong with it? I installed the older version, it gives me the same error as well
