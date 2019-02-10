From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs,bcachefs-tools: 20190123
Date: Sun, 10 Feb 2019 01:15:43 +0000
Message-ID: <54752.c462094709@nixpkgs.nixlore.dev>
In-Reply-To: <54752@nixpkgs.nixlore.dev>
References: <54752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54752#issuecomment-462094709
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like people should refrain from using zstd for now, see the linked issue. I thought it was just  something weird about my system but looks like that is at fault - I don't think you have to reproduce now that we've found the factor.
