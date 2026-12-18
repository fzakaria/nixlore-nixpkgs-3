From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 12:31:52 +0000
Message-ID: <602827.c7840441865@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7840441865
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my mistake, didn't realize this was already packaged with the newer version.

@odygrd hi! Thanks for updating the upstream code, that helps a lot. If that weren't the case, I'd be fine with adding the new 10.1 package temporarily, but now that your patch is available, we could actually apply it to iw4x ahead of time and wouldn't need a separate quill-log package at all. @andrew-field what do you think about that approach?
