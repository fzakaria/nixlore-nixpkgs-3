From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ptpython: 2.0.6 -> 3.0.1
Date: Fri, 27 Mar 2020 17:17:40 +0000
Message-ID: <83401.r383054631@nixpkgs.nixlore.dev>
In-Reply-To: <83401@nixpkgs.nixlore.dev>
References: <83401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83401#pullrequestreview-383054631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are also broken on master
```
https://github.com/NixOS/nixpkgs/pull/83401
1 package marked as broken and skipped:
ihaskell

1 package blacklisted:
tests.nixos-functions.nixosTest-test

21 package failed to build:
ape fluidasserts litecli papis python37Packages.datashader python37Packages.dftfit python37Packages.google_cloud_bigquery python37Packages.intake python37Packages.robotframework-tools python37Packages.scikit-tda python38Packages.datashader python38Packages.dftfit python38Packages.google_cloud_bigquery python38Packages.intake python38Packages.modeled python38Packages.moretools python38Packages.papis python38Packages.robotframework-tools python38Packages.scikit-tda python38Packages.zetup topydo

164 package built:
adafruit-ampy aws_shell cq-editor deeptools fdroidserver gnome3.accerciser jira-cli john jupyter lexicon mycli nbstripout pantalaimon paperless pgcli python37Packages.Nikola python37Packages.Pweave python37Packages.altair python37Packages.androguard python37Packages.ansible-kernel python37Packages.bash_kernel python37Packages.bugwarrior python37Packages.caffe python37Packages.chart-studio python37Packages.click-repl python37Packages.colorcet python37Packages.cufflinks python37Packages.dash python37Packages.greatfet python37Packages.holoviews python37Packages.hvplot python37Packages.ipdb python37Packages.ipdbplugin python37Packages.ipykernel python37Packages.ipympl python37Packages.ipyparallel python37Packages.ipython python37Packages.ipywidgets python37Packages.jira python37Packages.jupyter python37Packages.jupyter_client python37Packages.jupyter_console python37Packages.jupyter_core python37Packages.jupyterhub python37Packages.jupyterhub-ldapauthenticator python37Packages.jupyterlab python37Packages.jupyterlab_launcher python37Packages.jupyterlab_server python37Packages.jupytext python37Packages.kmapper python37Packages.line_profiler python37Packages.mask-rcnn python37Packages.modeled python37Packages.moretools python37Packages.nbconflux python37Packages.nbconvert python37Packages.nbdime python37Packages.nbformat python37Packages.nbmerge python37Packages.nbsmoke python37Packages.nbsphinx python37Packages.nbval python37Packages.notebook python37Packages.notedown python37Packages.oauthenticator python37Packages.onnx python37Packages.optuna python37Packages.papermill python37Packages.phik python37Packages.plotly python37Packages.prompt_toolkit python37Packages.ptpython python37Packages.pygmo python37Packages.python-dotenv python37Packages.qiskit-terra python37Packages.qtconsole python37Packages.rpy2 python37Packages.runway-python python37Packages.scapy python37Packages.scikit-bio python37Packages.softlayer python37Packages.sopel spyder python37Packages.spyder-kernels python37Packages.spyder-kernels_0_5 python37Packages.spyder_3 python37Packages.vega python37Packages.widgetsnbextension python37Packages.zetup python38Packages.Pweave python38Packages.altair python38Packages.androguard python38Packages.ansible-kernel python38Packages.bash_kernel python38Packages.bugwarrior python38Packages.caffe python38Packages.chart-studio python38Packages.click-repl python38Packages.colorcet python38Packages.cufflinks python38Packages.dash python38Packages.greatfet python38Packages.holoviews python38Packages.hvplot python38Packages.ipdb python38Packages.ipdbplugin python38Packages.ipykernel python38Packages.ipympl python38Packages.ipyparallel python38Packages.ipython python38Packages.ipywidgets python38Packages.jira python38Packages.jupyter python38Packages.jupyter_client python38Packages.jupyter_console python38Packages.jupyter_core python38Packages.jupyterhub python38Packages.jupyterhub-ldapauthenticator python38Packages.jupyterlab python38Packages.jupyterlab_launcher python38Packages.jupyterlab_server python38Packages.jupytext python38Packages.kmapper python38Packages.line_profiler python38Packages.nbconflux python38Packages.nbconvert python38Packages.nbdime python38Packages.nbformat python38Packages.nbmerge python38Packages.nbsmoke python38Packages.nbsphinx python38Packages.nbval python38Packages.notebook python38Packages.notedown python38Packages.oauthenticator python38Packages.onnx python38Packages.papermill python38Packages.pgcli python38Packages.phik python38Packages.plotly python38Packages.prompt_toolkit python38Packages.ptpython python38Packages.pygmo python38Packages.python-dotenv python38Packages.qiskit-terra python38Packages.qtconsole python38Packages.rpy2 python38Packages.runway-python python38Packages.scapy python38Packages.scikit-bio python38Packages.softlayer python38Packages.sopel python38Packages.spyder-kernels python38Packages.spyder-kernels_0_5 python38Packages.vega python38Packages.widgetsnbextension sage sageWithDoc snakemake streamlit tebreak theharvester todoman xonsh
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
