From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: enable CONFIG_RTC_SYSTOHC
Date: Tue, 11 Nov 2014 12:35:48 +0000
Message-ID: <4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4939
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system time (wall clock) will be stored in the RTC specified by RTC_HCTOSYS_DEVICE approximately every 11 minutes if userspace reports synchronized NTP status.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4939
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
