From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Sun, 20 Dec 2026 18:33:14 +0000
Message-ID: <564869.c7892223347@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#issuecomment-7892223347
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@axelsimon I'm not sure exactly what they mean, but looking at the code (https://github.com/music-assistant/server/blob/994933fb5afab9d0585e41cb83b5d9a45d9ab7e3/music_assistant/helpers/app_vars.py#L52-L53) it should be possible to set those env variables. I think it might just be difficult to get keys from Qobuz (whatever that is, never heard of it).

If you have keys, great, it should just work, hopefully. If not, well, you can always extract them from the official MA wheel, at your own risk and against the project's desires.
