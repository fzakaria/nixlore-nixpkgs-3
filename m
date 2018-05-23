From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable schedutil cpufreq governor in default kernel builds?
Date: Wed, 23 May 2018 22:32:26 +0000
Message-ID: <41003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41003
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we set CONFIG_CPU_FREQ_GOV_SCHEDUTIL=m in default kernel builds?

Schedutil is a fairly new cpufreq governor which makes use of the cpu scheduler utilization data.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41003
