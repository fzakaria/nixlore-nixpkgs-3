From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 15:43:29 +0000
Message-ID: <602827.c7845372126@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7845372126
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218154329.OlpbVSETX0EABczYzAvLtxNNyCL_jHrJXWycPxVNo3U@z>

> Ah, my mistake, didn't realize this was already packaged with the newer version.
> 
> @odygrd hi! Thanks for updating the upstream code, that helps a lot. If that weren't the case, I'd be fine with adding the new 10.1 package temporarily, but now that your patch is available, we could actually apply it to iw4x ahead of time and wouldn't need a separate quill-log package at all. @andrew-field what do you think about that approach?

Yes indeed an upstream patch and/or intermediate nix patch seems cleaner than having two packages :) I hope it is merged soon. If only the bdep and bpkg projects would be updated to use the latest libodb and libodb-sqlite versions in the same way.
