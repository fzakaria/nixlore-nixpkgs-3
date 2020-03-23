From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 23 Mar 2020 12:55:34 +0000
Message-ID: <83021.c602572282@nixpkgs.nixlore.dev>
In-Reply-To: <83021@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#issuecomment-602572282
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I found that the code from original gcstar project appears to no longer be maintained but someone continued the work other place: https://gitlab.com/Kerenoc/GCstar/

So I applied those updates and fixed all the perl package dependencies... and now it should work with all types of collections
