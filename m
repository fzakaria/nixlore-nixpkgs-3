From: "joelthompson" <joelthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 17:01:07 +0000
Message-ID: <27508.c316767310@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#issuecomment-316767310
X-GitHub-Login: joelthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth -- I like your pattern. It looks like all the dependencies are fully specified at the top-level exhibitor, so I've pushed a new commit with the update, removing the project-info.json file. (I'll rebase and squish before merging so as to not pollute the history.)
