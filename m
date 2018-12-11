From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox{-esr,-bin,}: update to 64.0, 60.4.0esr
Date: Tue, 11 Dec 2018 23:31:04 +0000
Message-ID: <51863.c446403004@nixpkgs.nixlore.dev>
In-Reply-To: <51863@nixpkgs.nixlore.dev>
References: <51863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51863#issuecomment-446403004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, FF 64 fails to link libxul on my machine (no interesting log unfortunately):
```
collect2: error: ld returned 1 exit status
```

I used the other two for more than dozen minutes each, so I expect they'll be OK and pushed them.
