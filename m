From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: init at 3.2.0
Date: Mon, 01 Apr 2019 00:02:05 +0000
Message-ID: <58423.c478398094@nixpkgs.nixlore.dev>
In-Reply-To: <58423@nixpkgs.nixlore.dev>
References: <58423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58423#issuecomment-478398094
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @acyuta108 , thanks for making this package. I'm getting the following error:

```
EACCES: permission denied, open '/home/igm/.config/Cypress/cy/production/browsers/chrome/interactive/CypressExtension/background.js'
```

It looks like it's `chmod`ded to 0700, and it belongs to my user. Any ideas? Thanks!
