From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expand response files
Date: Mon, 31 Oct 2016 00:47:59 +0000
Message-ID: <19998.c257192935@nixpkgs.nixlore.dev>
In-Reply-To: <19998@nixpkgs.nixlore.dev>
References: <19998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19998#issuecomment-257192935
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagged WIP, because I found a problem building bison.  failed tests:

```
 81: Output file name: @@                            FAILED (output.at:229)
 82: Output file name: @{                            FAILED (output.at:230)
 83: Output file name: @}                            FAILED (output.at:231)
```
