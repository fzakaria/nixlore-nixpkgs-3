From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Sat, 30 Mar 2019 14:43:29 +0000
Message-ID: <44505.c478252212@nixpkgs.nixlore.dev>
In-Reply-To: <44505@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#issuecomment-478252212
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to run without erroring out, but the language selection seems to be buggy. I couldn't switch using something other than Arabic (or am to stupid to figure out where to click).

Any idea what fixed the `Namespace Gst not available` error now?

What about the version number? Readme in the upstream repo mentions 0.1.2, but there seem to be neither tags nor release tarballs. Could you ask upstream to make a release (maybe after the language selection is fixed)?
