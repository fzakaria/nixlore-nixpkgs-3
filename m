From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsd module: expose firmwarePCRs and kernelPCRs
Date: Sun, 02 Aug 2015 07:18:51 +0000
Message-ID: <9077.c126996050@nixpkgs.nixlore.dev>
In-Reply-To: <9077@nixpkgs.nixlore.dev>
References: <9077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9077#issuecomment-126996050
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexanderkjeldaas Thanks for the fast reply! PCR10 and PCR11 were just the values in the example from the manpage of tscd.conf. What do you think about PCR08-PCR12 as default to match TrustedGRUB2 (https://github.com/Sirrix-AG/TrustedGRUB2)?
