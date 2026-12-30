From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: run in an FHS env on Linux
Date: Wed, 30 Dec 2026 03:17:11 +0000
Message-ID: <587352.c8208410533@nixpkgs.nixlore.dev>
In-Reply-To: <587352@nixpkgs.nixlore.dev>
References: <587352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587352#issuecomment-8208410533
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't want to downplay the work done here, I would very much prefer packaging esp-idf instead of wrapping in FHS. However, that seems like a much larger task (likely involving cross-compilation) that is probably not easy. I'm fine with this approach for now, just wanted to throw that out there.

ESPHome seems to read this file to know what to download: https://github.com/espressif/esp-idf/blob/v6.1.1/tools/tools.json
