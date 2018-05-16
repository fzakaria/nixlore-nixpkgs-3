From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 21:57:58 +0000
Message-ID: <40578.c389679005@nixpkgs.nixlore.dev>
In-Reply-To: <40578@nixpkgs.nixlore.dev>
References: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578#issuecomment-389679005
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sorting through them! I agree with your findings, hooray this isn't seeing widespread use!

Alright so that reduces the utility of a setup-hook to avoid regressing, which is still probably useful but a bit less exciting :).
