From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: enable MPRIS by default
Date: Thu, 02 Apr 2020 13:26:13 +0000
Message-ID: <82558.c607845954@nixpkgs.nixlore.dev>
In-Reply-To: <82558@nixpkgs.nixlore.dev>
References: <82558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82558#issuecomment-607845954
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. LGTM, I've disabled the `withMPRIS` on darwin, because dbus is rarely used there, I hope you don't mind
