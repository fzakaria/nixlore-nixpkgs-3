From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:32:22 +0000
Message-ID: <606534.rc5035487455@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035487455
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223163222.WpuWYkTvy5gQgUMnB-DLuMcq5QHUY0HFhODPHnBrvmY@z>

> diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
> @@ -1,11 +1,21 @@
> [...]
> -index 2eea3bcff..055f8f2e8 100644
>  --- a/music_assistant/helpers/util.py
>  +++ b/music_assistant/helpers/util.py
> -@@ -1413,35 +1413,11 @@ async def _get_provider_module() -> ProviderModuleType:
> -         module = await import_module_in_thread(f".{domain}", "music_assistant.providers")
> -         return cast("ProviderModuleType", module)
> - 
> +@@ -1543,9 +1543,6 @@

This patch was LLM-Assisted
