From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get rid of most @rpath nonsense on Darwin
Date: Fri, 06 Oct 2017 13:09:20 +0000
Message-ID: <30150.c334749894@nixpkgs.nixlore.dev>
In-Reply-To: <30150@nixpkgs.nixlore.dev>
References: <30150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30150#issuecomment-334749894
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does dynamic library linkage work on darwin in general? (Just asking, I'm curious.) Do the binaries contain absolute paths to the .dylib files? If so, why does the concept of RPATH exist in the file format in the first place?
