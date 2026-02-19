From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 19 Feb 2026 12:46:36 +0000
Message-ID: <475318.c3927067037@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3927067037
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260219124636.efOLw1_LZvxe1OmlQ0XYk2Mg-_K_s2kazfBEDvtUNO8@z>

WebGPU isn't actually officially supported by Firefox on Linux yet but can be enabled from what I've just read online.

> WebGPU is available on Windows as of Firefox 141.
> WebGPU is available in macOS Tahoe 26 on ARM64 machines, as of Firefox 145.
> Support for Linux, Android, and Intel-based Macs is in progress.

If I set the config option, WebGPU work son firefox too now.

https://github.com/user-attachments/assets/0b095fb9-02fc-4d54-bf2c-464a98a58905
