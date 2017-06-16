From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python attempts to import incorrect script because of wrappGapps rename
Date: Fri, 16 Jun 2017 07:31:35 +0000
Message-ID: <26225.c308955203@nixpkgs.nixlore.dev>
In-Reply-To: <26225@nixpkgs.nixlore.dev>
References: <26225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26225#issuecomment-308955203
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks. Fortunately I was able to get it to stop the wrapping by removing the shebang, and setting the permissions to not be executable. Guess I'll consider this a solution.
