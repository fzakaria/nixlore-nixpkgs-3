From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'mail' from mailutils hardcodes /usr/sbin/sendmail
Date: Sun, 14 Jan 2018 10:20:42 +0000
Message-ID: <21008.c357501739@nixpkgs.nixlore.dev>
In-Reply-To: <21008@nixpkgs.nixlore.dev>
References: <21008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21008#issuecomment-357501739
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't know we previously had hardcoded the sendmail path. Apparently that was removed in 27a9ef8709bf0fe257a0e9acd13bb6b71d1244be.
