From: "mmgithub123" <mmgithub123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Mon, 09 Nov 2020 10:18:27 +0000
Message-ID: <84512.c723916506@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-723916506
X-GitHub-Login: mmgithub123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe  you  use the wrong python version.
use command:
which python 
see where the python command location ,and use command:
python --version
see which version python you used

it must be the same with you airflow installed(for example，if you install airflow used pip3 install apache-airflow, you must run
your python script use python3 xxx.py

good luck
