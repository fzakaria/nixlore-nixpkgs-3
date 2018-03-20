From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 4.15 -> 4.15.10
Date: Tue, 20 Mar 2018 22:59:53 +0000
Message-ID: <37497.c374785970@nixpkgs.nixlore.dev>
In-Reply-To: <37497@nixpkgs.nixlore.dev>
References: <37497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37497#issuecomment-374785970
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `linuxHeaders` can be blacklisted - typically no real benefit in upgrading it unless many packages start depending on new headers, and it always causes a full world recompile on Linux.
