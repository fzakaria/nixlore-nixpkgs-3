From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: remove dead npapi plugin code
Date: Sat, 18 Apr 2020 09:15:49 +0000
Message-ID: <85307.c615817544@nixpkgs.nixlore.dev>
In-Reply-To: <85307@nixpkgs.nixlore.dev>
References: <85307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85307#issuecomment-615817544
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed this PR before. It would have been great if the `throw` could have been a `warn` for some period of time to avoid hard breaking of existing configurations.
