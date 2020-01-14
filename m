From: "SergeevPavel" <SergeevPavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JNI with jdk10 on macOS delegates to system installed jdk
Date: Tue, 14 Jan 2020 15:16:27 +0000
Message-ID: <48197.c574223085@nixpkgs.nixlore.dev>
In-Reply-To: <48197@nixpkgs.nixlore.dev>
References: <48197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48197#issuecomment-574223085
X-GitHub-Login: SergeevPavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe linking with `libjli.dylib` will solve you problem. I'm not sure what the difference, but it also have `JNI_CreateJavaVM` function and it works for me.
