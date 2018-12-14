From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Fri, 14 Dec 2018 03:00:03 +0000
Message-ID: <10888.c447197074@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-447197074
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In regards to log directories, the common solution I've seen is to create directories and such for runtime state in the service's unit.  

I personally would vote for option three if an error message could indicate what action the user should take.  This would keep everything predicable while letting the user know the best course of action to proceed.
