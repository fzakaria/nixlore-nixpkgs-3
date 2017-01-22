From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.16.2 -> 2.18.3
Date: Sun, 22 Jan 2017 18:06:16 +0000
Message-ID: <22033.c274347473@nixpkgs.nixlore.dev>
In-Reply-To: <22033@nixpkgs.nixlore.dev>
References: <22033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22033#issuecomment-274347473
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failed :  https://s3.amazonaws.com/archive.travis-ci.org/jobs/194238700/log.txt

~~~
Scanning dependencies of target pyplugin-installer
[ 96%] Generating ui_qgsplugininstallerfetchingbase.py
[ 96%] Generating ui_qgsplugininstallerinstallingbase.py
[ 96%] Generating ui_qgsplugininstallerpluginerrorbase.py
[ 96%] Generating ui_qgsplugininstallerrepositorybase.py
[ 96%] Built target pyplugin-installer
[ 96%] Building CXX object src/app/CMakeFiles/qgis_app.dir/moc_qgsmaptoolidentifyaction.cxx.o
[ 96%] Building CXX object src/app/CMakeFiles/qgis_app.dir/moc_qgsmaptoolmeasureangle.cxx.o


The job exceeded the maximum time limit for jobs, and has been terminated.
~~~
