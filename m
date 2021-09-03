From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Fri, 03 Sep 2021 19:24:07 +0000
Message-ID: <59209.c912760161@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-912760161
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent over an hour debugging a process substitution failing with `/dev/fd/63: line 14: complete: command not found`. This issue was the cause and `bashInteractive` solved it (I had not even know there is a distinction between `bash` and `bashInteractive`).
