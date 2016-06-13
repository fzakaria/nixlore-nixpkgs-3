From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Mon, 13 Jun 2016 16:26:53 +0000
Message-ID: <16017.c225633862@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-225633862
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I don't like the idea that sharing libraries is killed, and that reusing libraries potentially need special metadata in json.

How does it work with e.g. a library that needs a C dependency?

Where's it written that it's a better structure and that it gives more space to metadata?
