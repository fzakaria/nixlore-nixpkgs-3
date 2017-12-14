From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.XlsxWriter: init at 1.0.2
Date: Thu, 14 Dec 2017 12:45:41 +0000
Message-ID: <32662.c351701152@nixpkgs.nixlore.dev>
In-Reply-To: <32662@nixpkgs.nixlore.dev>
References: <32662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32662#issuecomment-351701152
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to add an alias `xlsxwriter` so the package would also be found with lower case letters only?

For now, no, because more attributes makes it only harder to correctly do an override. Long term, I hope pypa/conveyor#12 is implemented so we can use normalized names for Python packages.
