From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'os/availability.h' file not found #include <os/availability.h>
Date: Mon, 13 Mar 2017 20:12:53 +0000
Message-ID: <23859.c286228924@nixpkgs.nixlore.dev>
In-Reply-To: <23859@nixpkgs.nixlore.dev>
References: <23859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23859#issuecomment-286228924
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bad sign that it's using `/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFAvailability.h` in the first place, which indicates that the build is impure.
