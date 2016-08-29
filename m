From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Add deprecation banner to all pages
Date: Mon, 29 Aug 2016 19:03:49 +0000
Message-ID: <16918.c243222147@nixpkgs.nixlore.dev>
In-Reply-To: <16918@nixpkgs.nixlore.dev>
References: <16918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16918#issuecomment-243222147
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas That will make documentation disappear for users (from their perspective) in the meantime, though, and that doesn't seem like a good approach.

I'd suggest the following instead:
1. Add a global deprecation warning to the wiki ("this information might be outdated", etc.)
2. Work out how to restructure the documentation to be more searchable and manageable (is there an issue for this already?)
3. Actually remove the wiki

That would keep users from relying on inaccurate information, and at the same time make sure that the availability of documentation doesn't _worsen_ for a period of time,
