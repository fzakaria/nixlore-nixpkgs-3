From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 28 Jul 2026 12:30:09 +0000
Message-ID: <513841.c5104158216@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-5104158216
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728123009.hknSLxGR2YX1ocZmIe7musXGYEfVxO8euZhLg-xitks@z>

Could this be updated to 0.9.45? Current model versions are incompatible with older versions of the server:

```
[FLM]  New version detected! (current v0.9.37, latest v0.9.45)
[FLM]  Download link: https://github.com/FastFlowLM/FastFlowLM/releases/latest/download/flm-setup.exe
[FLM]  Using user-specified port: 52625
[FLM]  Loading model: /var/lib/flm/models/Whisper-V3-Turbo-NPU2
[WARNING]  Local model version: 0.9.45 > 0.9.37
[WARNING]  This model may not be compatible with the current FLM version.
[WARNING]  Please update FLM to the latest version.
flm.service: Deactivated successfully.
```
