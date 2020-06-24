From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Wed, 24 Jun 2020 07:06:01 +0000
Message-ID: <38451.c648635935@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-648635935
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so the file in question is the one referenced above, `win-dll-link.sh`. It still exists and is still executed, but does not do anything. I will try to figure out why and how to fix it. It looks like that work was already started, then abandoned because nobody had time. I have plenty of time :P
