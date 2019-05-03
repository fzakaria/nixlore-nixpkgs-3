From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add MSSQL driver.
Date: Fri, 03 May 2019 13:39:29 +0000
Message-ID: <55626.c489098649@nixpkgs.nixlore.dev>
In-Reply-To: <55626@nixpkgs.nixlore.dev>
References: <55626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55626#issuecomment-489098649
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I've just fixed a regression, the set CLASS wasn't picked up correctly. Please give it another spin, it should work now.
