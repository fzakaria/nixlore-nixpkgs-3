From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql: mysql postStart fails if initialScript and/or initialDatabases take too long
Date: Fri, 29 Apr 2016 02:19:36 +0000
Message-ID: <14730.c215612534@nixpkgs.nixlore.dev>
In-Reply-To: <14730@nixpkgs.nixlore.dev>
References: <14730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14730#issuecomment-215612534
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me this is a helpful feature to have, and the documentation itself hints this should be for very minimal scripts:

> A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database

Perhaps the solution here is to document the limitation, and call it a day?
