From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Thu, 30 May 2019 23:32:23 +0000
Message-ID: <62175.c497522298@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-497522298
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FPtje I'm not a WordPress admin so I can't tell you've I've run an update yet. My plan was to install a WordPress site with with existing subservice and then migrate it, hopefully with as few manual steps as possible.

Are you in a position you could clone your database to a test environment and try this new module after I write out migration steps?

Are you able to share (relevant) bits of your httpd and wordpress config?

Do you make use of the `.package` option to keep your installation up to date? How about the `.languages` option?

Thanks for any info you can provide!
