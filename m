From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java version shipped with android studio not runnable
Date: Sun, 13 Oct 2019 07:35:31 +0000
Message-ID: <66293.c541394882@nixpkgs.nixlore.dev>
In-Reply-To: <66293@nixpkgs.nixlore.dev>
References: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293#issuecomment-541394882
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue for me, build tools inside the android sdk downloaded by Android Studio fail to find libraries, among which `zlib` (`libz`) is prominent. Trying to find a way here to make things work.
