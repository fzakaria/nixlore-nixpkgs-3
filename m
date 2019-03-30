From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Sat, 30 Mar 2019 15:00:51 +0000
Message-ID: <44505.c478253772@nixpkgs.nixlore.dev>
In-Reply-To: <44505@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#issuecomment-478253772
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the language selection seems to be buggy. I couldn't switch using something other than Arabic (or am to stupid to figure out where to click).

Yes you need to fix in the preference, it wont work from start screen.

> Any idea what fixed the Namespace Gst not available error now?

Can't be sure since i didn't have this problem with my old git tree. I think the alias gobjectIntrospection wont work but in my old tree, that was the official name.

> What about the version number? Readme in the upstream repo mentions 0.1.2, but there seem to be neither tags nor release tarballs. Could you ask upstream to make a release (maybe after the language selection is fixed)?

If there is no tagged i take the latest that fix things for us ( https://github.com/RaaH/gscrabble/issues/3 )
and since i've already 2 PR pending on this, i'll wait finish french translation and more worried bug without ask for a release. It took 7 months for jtojnar to have an answer ...
