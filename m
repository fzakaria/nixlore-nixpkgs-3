From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Tue, 22 Oct 2019 02:25:29 +0000
Message-ID: <70885.c544781913@nixpkgs.nixlore.dev>
In-Reply-To: <70885@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#issuecomment-544781913
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, it looks like there's tests available in the source, but one fails, are you sure this tool is working correctly? (seems to work for me but i just ran it once)
("/bin/bash" will also have to be replaced if you intend to use those tests, but building will fail if the test fails)
