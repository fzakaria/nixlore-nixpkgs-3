From: "Nukama" <Nukama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change default timezone to UTC.
Date: Sun, 14 Dec 2014 15:04:30 +0000
Message-ID: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332
X-GitHub-Login: Nukama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change default timezone to Coordinated Universal Time UTC [0] to reflect latest time standard [1] [2]. 
Not to confuse with its predecessor GMT [3].

Let the user define the timezone, and not default to a timezone limited to parts of Europe (CET) [4].

The timezone can also be specified per user rule:
export TZ="/usr/share/zoneinfo/Europe/Amsterdam"

Best Regards,
Hakisho Nukama

[0] https://en.wikipedia.org/wiki/Universal_Time
[1] https://en.wikipedia.org/wiki/Time_standard
[2] https://en.wikipedia.org/wiki/ISO_8601
[3] https://en.wikipedia.org/wiki/Greenwich_Mean_Time
[4] https://en.wikipedia.org/wiki/Central_European_Time

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5332
base-commit: 3d74b3810104878527f0fde8aad65908579a504e
