From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Mon, 21 Dec 2026 16:24:24 +0000
Message-ID: <564869.c7918943277@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#issuecomment-7918943277
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia Thanks. Unfortunately, I have tried setting both `MASS_APP_VAR_QOBUZ_APP_ID` and `MASS_APP_VAR_QOBUZ_APP_SECRET` and `MASS_APP_VARS_FILE` (with a json file that I'v not been able to confirm is in the right format) and no luck, I just get the non-descript error: The data provided is invalid or could not be processed.

Could also be the provider itself at this point, I'll try with the upstream development version and report back.
