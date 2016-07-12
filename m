From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Security] 16.03 ntpd vulnerable
Date: Tue, 12 Jul 2016 20:09:10 +0000
Message-ID: <16892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16892
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://www.kb.cert.org/vuls/id/321640

4.2.8p8 is available upstream, you are shipping 4.2.8p6. 

If openntpd offers the same features as a simple configuration for ntpd, perhaps it would be better to steer people towards using openntpd. If there are no must have features in ntpd, I would like to see a complete deprecation of ntpd as I have the impression that openntpd actually is better. 

The first issue is a technical issue; the second is more open to debate. For something as fundamental as ntpd, I'd like to see automated packaging too. I.e., there is no reason why there shouldn't be a package available for the latest _stable_ version of ntpd within one hour after publication (it just requires polling their website every hour).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16892
