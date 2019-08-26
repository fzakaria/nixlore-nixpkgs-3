From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Mon, 26 Aug 2019 19:52:24 +0000
Message-ID: <65026.c525005627@nixpkgs.nixlore.dev>
In-Reply-To: <65026@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#issuecomment-525005627
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I agree that It could add to complexity and would need to be very explicit what is happening. Having something like this would be extremely helpful in these cases were we need to break the rules of multiple packages in nixpkgs. For example here I only want to change the verisons of two packages https://github.com/NixOS/nixpkgs/blob/fd7eef6dcf212e8e164f2201b7e58bb63247f290/pkgs/development/python-modules/apache-airflow/default.nix#L53-L73
