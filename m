From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvino: 2026.4.0 -> 2026.5.1
Date: Wed, 18 Nov 2026 02:24:49 +0000
Message-ID: <589326.r5949917986@nixpkgs.nixlore.dev>
In-Reply-To: <589326@nixpkgs.nixlore.dev>
References: <589326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589326#pullrequestreview-5949917986
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118022449.HxvH36CeVEadJCDXg4-SE7xKxdDaPIIj9zG1LC-PCqc@z>

Approved.

LGTM. Built all three on x86_64-linux:

- `openvino-genai` `checkPhase`: 673 tests passed
- Intel NPU with `whisper-large-v3-turbo-int8-ov`: same transcript before and after, and blobs compiled by 2026.4.0 still import

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
