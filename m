From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Fri, 24 Apr 2020 17:14:25 +0000
Message-ID: <84512.c619139944@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-619139944
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ingenieroariel `buildPythonPackage` has a `pythonImportsCheck` that I think should be usable here
